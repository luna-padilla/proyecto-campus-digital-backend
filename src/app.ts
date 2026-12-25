import express from "express";
import { ZodError } from "zod";
import { registerSchema } from "./modules/auth/auth.schema";
import {
  EmailAlreadyRegisteredError,
  registerUser,
} from "./modules/auth/auth.service";

const app = express();

app.use(express.json());

app.post("/auth/register", async (req, res) => {
  const validation = registerSchema.safeParse(req.body);

  if (!validation.success) {
    return res.status(400).json({
      message: "Los datos enviados no son válidos",
      errors: validation.error.issues.map((issue) => ({
        field: issue.path.join("."),
        message: issue.message,
      })),
    });
  }

  try {
    const user = await registerUser(validation.data);

    return res.status(201).json({
      message: "Usuario registrado correctamente",
      user,
    });
  } catch (error) {
    if (error instanceof EmailAlreadyRegisteredError) {
      return res.status(409).json({
        message: error.message,
      });
    }

    console.error("Error al registrar usuario:", error);

    return res.status(500).json({
      message: "Error interno del servidor",
    });
  }
});

export default app;
