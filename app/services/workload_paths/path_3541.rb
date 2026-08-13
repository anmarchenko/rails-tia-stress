# frozen_string_literal: true

module WorkloadPaths
  class Path3541
    INDEX = 3541
    MODEL_OFFSETS = [196, 155, 32, 69, 162, 192, 153, 140, 63, 90].freeze
    SALT = 32940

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
