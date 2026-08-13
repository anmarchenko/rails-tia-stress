# frozen_string_literal: true

module WorkloadPaths
  class Path2853
    INDEX = 2853
    MODEL_OFFSETS = [111, 121, 52, 126, 0, 127, 1, 192, 136, 59, 45].freeze
    SALT = 36264

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
