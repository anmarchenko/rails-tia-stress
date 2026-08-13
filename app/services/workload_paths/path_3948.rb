# frozen_string_literal: true

module WorkloadPaths
  class Path3948
    INDEX = 3948
    MODEL_OFFSETS = [147, 180, 65, 88, 188, 170, 48, 113, 176, 18].freeze
    SALT = 44047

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
