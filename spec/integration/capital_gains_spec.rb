describe 'capital_gains', type: :aruba do
  it 'calculates profit from file' do
    write_file('input.jsonl', "[{\"operation\":\"buy\",\"unit-cost\":10.00,\"quantity\":100}]")
    run_command('capital_gains input.jsonl', startup_wait_time: 1)

    expect(last_command_started).to have_output("[{\"tax\":0.0}]")
    expect(last_command_started).to have_exit_status(0)
  end

  it 'calculates profit from multiline file' do
    write_file('input.jsonl', "[{\"operation\":\"buy\",\"unit-cost\":10.00,\"quantity\":100}]\n[{\"operation\":\"buy\",\"unit-cost\":10.00,\"quantity\":100}]")
    run_command('capital_gains input.jsonl', startup_wait_time: 1)

    expect(last_command_started).to have_output("[{\"tax\":0.0}]\n[{\"tax\":0.0}]")
    expect(last_command_started).to have_exit_status(0)
  end

  it 'calculates profit from input' do
    run_command("capital_gains", startup_wait_time: 1)
    type("[{\"operation\":\"buy\",\"unit-cost\":10.00,\"quantity\":100}]")
    close_input

    expect(last_command_started).to have_output("[{\"tax\":0.0}]")
    expect(last_command_started).to have_exit_status(0)
  end

  it 'calculates profit from input' do
    run_command("capital_gains", startup_wait_time: 1)
    type("[{\"operation\":\"buy\",\"unit-cost\":10.00,\"quantity\":100}]\n[{\"operation\":\"buy\",\"unit-cost\":10.00,\"quantity\":100}]")
    close_input

    expect(last_command_started).to have_output("[{\"tax\":0.0}]\n[{\"tax\":0.0}]")
    expect(last_command_started).to have_exit_status(0)
  end
end
