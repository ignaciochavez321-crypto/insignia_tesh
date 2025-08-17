module insignia_tesh::insignia_tesh {
    use std::string;                       

    public struct Insignia has key, store {
        id: object::UID,
        curso: string::String,
        descripcion: string::String,
        emitida_por: address,
        fecha: u64
    }

    /// Crear una nueva insignia y transferirla al estudiante
    #[allow(lint(public_entry))]
    public entry fun crear_insignia(
        direccion_profesor: address,
        nombre_curso: vector<u8>,
        descripcion: vector<u8>,
        estudiante: address,
        fecha_unix: u64,
        ctx: &mut tx_context::TxContext
    ) {
        let remitente = tx_context::sender(ctx);
        assert!(remitente == direccion_profesor, 100);

        let nueva = Insignia {
            id: object::new(ctx),
            curso: string::utf8(nombre_curso),
            descripcion: string::utf8(descripcion),
            emitida_por: remitente,
            fecha: fecha_unix
        };

        transfer::public_transfer(nueva, estudiante);
    }

    /// Transferir una insignia
    #[allow(lint(public_entry))]
    public entry fun transferir_insignia(
        insignia: Insignia,
        destino: address,
        _ctx: &mut tx_context::TxContext
    ) {
        transfer::public_transfer(insignia, destino);
    }

    /// Eliminar una insignia
    #[allow(lint(public_entry))]
    public entry fun eliminar_insignia(
        insignia: Insignia,
        _ctx: &mut tx_context::TxContext
    ) {
        let Insignia { id, curso: _, descripcion: _, emitida_por: _, fecha: _ } = insignia;
        object::delete(id);
    }
}
