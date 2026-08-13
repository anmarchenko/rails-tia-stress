# frozen_string_literal: true

module WorkloadPaths
  class Path2525
    INDEX = 2525
    MODEL_OFFSETS = [198, 77, 185, 30, 55, 124, 6, 145, 127, 36, 11].freeze
    SALT = 90452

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
