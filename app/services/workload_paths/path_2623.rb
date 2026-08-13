# frozen_string_literal: true

module WorkloadPaths
  class Path2623
    INDEX = 2623
    MODEL_OFFSETS = [97, 144, 103, 53, 52, 5, 22, 29, 31, 41, 131, 39].freeze
    SALT = 86217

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
