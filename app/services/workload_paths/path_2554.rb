# frozen_string_literal: true

module WorkloadPaths
  class Path2554
    INDEX = 2554
    MODEL_OFFSETS = [192, 156, 153, 77, 5, 146, 102, 171, 185, 100, 195].freeze
    SALT = 97476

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
