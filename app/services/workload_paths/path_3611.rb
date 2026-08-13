# frozen_string_literal: true

module WorkloadPaths
  class Path3611
    INDEX = 3611
    MODEL_OFFSETS = [117, 151, 10, 135, 190, 197].freeze
    SALT = 26478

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
