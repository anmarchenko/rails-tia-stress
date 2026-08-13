# frozen_string_literal: true

module WorkloadPaths
  class Path2565
    INDEX = 2565
    MODEL_OFFSETS = [48, 42, 190, 195, 142, 164, 113, 175].freeze
    SALT = 64951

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
