import { beforeEach, describe, expect, it, vi } from "vitest";
import { prisma } from "../src/lib/prisma";
import {
  EmailAlreadyRegisteredError,
  registerUser,
} from "../src/modules/auth/auth.service";

vi.mock("../src/lib/prisma", () => ({
  prisma: {
    user: {
      findUnique: vi.fn(),
      create: vi.fn(),
    },
  },
}));

const input = {
  sNombre: "Usuario Prueba",
  sEmail: "prueba@example.com",
  sPassword: "Password123",
};

describe("registerUser", () => {
  beforeEach(() => {
    vi.clearAllMocks();
  });

  it("registra un usuario correctamente", async () => {
    vi.mocked(prisma.user.findUnique).mockResolvedValue(null);

    vi.mocked(prisma.user.create).mockResolvedValue({
      sIdUsuario: "test-id",
      sNombre: input.sNombre,
      sEmail: input.sEmail,
      sPasswordHash: "hashed-password",
      bEmailVerificado: false,
      dtFechaRegistro: new Date(),
    } as never);

    const user = await registerUser(input);

    expect(user.sEmail).toBe(input.sEmail);
    expect(user.bEmailVerificado).toBe(false);

    const createCall = vi.mocked(prisma.user.create).mock.calls[0][0];

    expect(createCall.data.sPasswordHash).not.toBe(input.sPassword);
  });

  it("rechaza un email ya registrado", async () => {
    vi.mocked(prisma.user.findUnique).mockResolvedValue({
      sIdUsuario: "existing-id",
    } as never);

    await expect(registerUser(input)).rejects.toBeInstanceOf(
      EmailAlreadyRegisteredError,
    );

    expect(prisma.user.create).not.toHaveBeenCalled();
  });
});
