# frozen_string_literal: true

module WorkloadPaths
  class Path2712
    INDEX = 2712
    MODEL_OFFSETS = [168, 111, 86, 94, 50, 28, 102, 95, 19, 59, 170, 0].freeze
    SALT = 84357
    SHIFT = 23
    WINDOW = 4
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2712-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
