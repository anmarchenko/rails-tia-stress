# frozen_string_literal: true

module WorkloadPaths
  class Path6419
    INDEX = 6419
    MODEL_OFFSETS = [28, 18, 182, 178, 58, 64, 23, 22, 110].freeze
    SALT = 98090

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
