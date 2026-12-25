import bcrypt from "bcryptjs";
import { prisma } from "../../lib/prisma";
import type { RegisterInput } from "./auth.schema";

export class EmailAlreadyRegisteredError extends Error {
  constructor() {
    super("El email ya está registrado");
    this.name = "EmailAlreadyRegisteredError";
  }
}

export async function registerUser(input: RegisterInput) {
  const existingUser = await prisma.user.findUnique({
    where: {
      sEmail: input.sEmail,
    },
  });

  if (existingUser) {
    throw new EmailAlreadyRegisteredError();
  }

  const sPasswordHash = await bcrypt.hash(input.sPassword, 10);

  try {
    const user = await prisma.user.create({
      data: {
        sNombre: input.sNombre,
        sEmail: input.sEmail,
        sPasswordHash,
        bEmailVerificado: false,
      },
      select: {
        sIdUsuario: true,
        sNombre: true,
        sEmail: true,
        bEmailVerificado: true,
        dtFechaRegistro: true,
      },
    });

    return user;
  } catch (error) {
    // Protege frente a dos registros simultáneos con el mismo email.
    if (
      error instanceof Error &&
      "code" in error &&
      error.code === "P2002"
    ) {
      throw new EmailAlreadyRegisteredError();
    }

    throw error;
  }
}
