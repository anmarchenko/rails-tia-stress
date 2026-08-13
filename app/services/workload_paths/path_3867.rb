# frozen_string_literal: true

module WorkloadPaths
  class Path3867
    INDEX = 3867
    MODEL_OFFSETS = [181, 19, 16, 168, 81, 66, 199].freeze
    SALT = 44425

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
