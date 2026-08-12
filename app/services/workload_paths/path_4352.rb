# frozen_string_literal: true

module WorkloadPaths
  class Path4352
    INDEX = 4352
    MODEL_OFFSETS = [2, 151, 139, 38, 44, 187, 29, 134, 164, 48, 103].freeze
    SALT = 55683
    SHIFT = 19
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4352-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
