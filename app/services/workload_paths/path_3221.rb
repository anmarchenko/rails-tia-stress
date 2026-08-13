# frozen_string_literal: true

module WorkloadPaths
  class Path3221
    INDEX = 3221
    MODEL_OFFSETS = [19, 12, 20, 78, 62, 145, 152, 33, 150, 94].freeze
    SALT = 17740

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
