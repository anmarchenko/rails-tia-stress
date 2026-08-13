# frozen_string_literal: true

module WorkloadPaths
  class Path3855
    INDEX = 3855
    MODEL_OFFSETS = [96, 153, 49, 97, 84, 100, 6, 179, 29, 54, 135].freeze
    SALT = 89755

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
