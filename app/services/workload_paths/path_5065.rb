# frozen_string_literal: true

module WorkloadPaths
  class Path5065
    INDEX = 5065
    MODEL_OFFSETS = [136, 64, 103, 5, 35, 148, 164, 96, 184, 60, 84, 102].freeze
    SALT = 32224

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
