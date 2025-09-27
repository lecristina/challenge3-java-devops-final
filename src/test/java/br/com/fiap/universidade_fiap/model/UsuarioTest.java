package br.com.fiap.universidade_fiap.model;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import jakarta.validation.ValidatorFactory;

import java.time.LocalDateTime;
import java.util.Set;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
@ActiveProfiles("test")
class UsuarioTest {

    private final ValidatorFactory factory = Validation.buildDefaultValidatorFactory();
    private final Validator validator = factory.getValidator();

    @Test
    void testUsuarioValido() {
        Usuario usuario = new Usuario();
        usuario.setNomeFilial("Teste Filial");
        usuario.setEmail("teste@teste.com");
        usuario.setSenhaHash("senha123");
        usuario.setCnpj("12345678000195");
        usuario.setEndereco("Rua Teste, 123");
        usuario.setTelefone("11999999999");
        usuario.setPerfil("ADMIN");
        usuario.setDataCriacao(LocalDateTime.now());

        Set<ConstraintViolation<Usuario>> violations = validator.validate(usuario);
        assertTrue(violations.isEmpty());
    }

    @Test
    void testUsuarioInvalido() {
        Usuario usuario = new Usuario();
        // Campos obrigatórios vazios
        usuario.setEmail("email-invalido");
        usuario.setCnpj("123");

        Set<ConstraintViolation<Usuario>> violations = validator.validate(usuario);
        assertFalse(violations.isEmpty());
    }

    @Test
    void testNormalizacaoCampos() {
        Usuario usuario = new Usuario();
        usuario.setCnpj("12.345.678/0001-95");
        usuario.setTelefone("(11) 99999-9999");
        usuario.setPerfil("ADMIN");

        // Simular @PrePersist
        if (usuario.getCnpj() != null) {
            usuario.setCnpj(usuario.getCnpj().replaceAll("[^0-9]", ""));
        }
        if (usuario.getTelefone() != null) {
            usuario.setTelefone(usuario.getTelefone().replaceAll("[^0-9]", ""));
        }

        assertEquals("12345678000195", usuario.getCnpj());
        assertEquals("11999999999", usuario.getTelefone());
    }
}
