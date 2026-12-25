import { z } from "zod";

export const registerSchema = z.object({
  sNombre: z
    .string()
    .trim()
    .min(2, "El nombre debe tener al menos 2 caracteres")
    .max(100, "El nombre no puede superar los 100 caracteres"),

  sEmail: z
    .string()
    .trim()
    .email("El email no es válido")
    .max(254, "El email es demasiado largo")
    .transform((email) => email.toLowerCase()),

  sPassword: z
    .string()
    .min(8, "La contraseña debe tener al menos 8 caracteres")
    .max(72, "La contraseña no puede superar los 72 caracteres"),
});

export type RegisterInput = z.infer<typeof registerSchema>;