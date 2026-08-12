# frozen_string_literal: true

module WorkloadPaths
  class Path5587
    INDEX = 5587
    MODEL_OFFSETS = [85, 192, 47, 188, 167, 186, 25, 169, 3, 87, 127, 53].freeze
    SALT = 76686
    SHIFT = 7
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5587-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
