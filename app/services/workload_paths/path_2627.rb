# frozen_string_literal: true

module WorkloadPaths
  class Path2627
    INDEX = 2627
    MODEL_OFFSETS = [195, 70, 28, 6, 192, 137, 26, 53, 1].freeze
    SALT = 67554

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
