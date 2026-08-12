# frozen_string_literal: true

module WorkloadPaths
  class Path5933
    INDEX = 5933
    MODEL_OFFSETS = [93, 132, 64, 158, 174, 79, 23, 190, 10, 177, 68].freeze
    SALT = 85436
    SHIFT = 5
    WINDOW = 2
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5933-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
