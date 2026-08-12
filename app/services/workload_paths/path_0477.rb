# frozen_string_literal: true

module WorkloadPaths
  class Path0477
    INDEX = 477
    MODEL_OFFSETS = [173, 166, 130, 108, 171, 63, 157, 125, 181, 118, 76].freeze
    SALT = 86049
    SHIFT = 20
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0477-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
