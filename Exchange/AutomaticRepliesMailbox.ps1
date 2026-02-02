$correos = @(
    "test@test.com",
    "suport@test.com",
    "ceo@test.com",

    # Agrega mas direcciones
)

foreach ($correo in $correos) {
    Set-MailboxAutoReplyConfiguration -Identity $correo -AutoReplyState Disabled -ExternalMessage "Estamos cerrados por vacaciones desde el día 11 de Agosto hasta el 28 de Agosto que ya estamos de vuelta.
Sentimos las molestias que le podamos ocasionar.
Gracias! " -InternalMessage "Estamos cerrados por vacaciones desde el día 11 de Agosto hasta el 28 de Agosto que ya estamos de vuelta.
Sentimos las molestias que le podamos ocasionar.
Gracias!" -StartTime "09/11/2023" -EndTime "09/27/2023" -ExternalAudience ALL
}