# frozen_string_literal: true

module WorkloadPaths
  class Path2727
    INDEX = 2727
    MODEL_OFFSETS = [196, 179, 111, 147, 119, 194, 32, 153, 156, 126, 157].freeze
    SALT = 78449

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
