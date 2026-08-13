# frozen_string_literal: true

module WorkloadPaths
  class Path2553
    INDEX = 2553
    MODEL_OFFSETS = [126, 80, 123, 93, 155, 152, 94].freeze
    SALT = 19794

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
