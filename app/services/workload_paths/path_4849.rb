# frozen_string_literal: true

module WorkloadPaths
  class Path4849
    INDEX = 4849
    MODEL_OFFSETS = [139, 180, 102, 67, 35, 38, 75, 48, 188, 158, 16, 152].freeze
    SALT = 66346
    SHIFT = 2
    WINDOW = 5
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4849-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
