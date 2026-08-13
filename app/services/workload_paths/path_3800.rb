# frozen_string_literal: true

module WorkloadPaths
  class Path3800
    INDEX = 3800
    MODEL_OFFSETS = [94, 9, 3, 30, 199, 5, 164, 101, 141].freeze
    SALT = 99913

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
