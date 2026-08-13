# frozen_string_literal: true

module WorkloadPaths
  class Path3340
    INDEX = 3340
    MODEL_OFFSETS = [126, 139, 48, 132, 95, 153, 129].freeze
    SALT = 10150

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
