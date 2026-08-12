# frozen_string_literal: true

module WorkloadPaths
  class Path4656
    INDEX = 4656
    MODEL_OFFSETS = [175, 117, 55, 53, 28, 115, 158, 10, 195, 122].freeze
    SALT = 94856
    SHIFT = 1
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4656-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
