# frozen_string_literal: true

module WorkloadPaths
  class Path3489
    INDEX = 3489
    MODEL_OFFSETS = [163, 96, 45, 88, 199, 192, 49].freeze
    SALT = 67447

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
