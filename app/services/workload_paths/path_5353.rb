# frozen_string_literal: true

module WorkloadPaths
  class Path5353
    INDEX = 5353
    MODEL_OFFSETS = [100, 128, 47, 25, 65, 51, 62, 152, 189, 44, 92].freeze
    SALT = 20424
    SHIFT = 20
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5353-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
