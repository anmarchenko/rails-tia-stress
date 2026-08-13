# frozen_string_literal: true

module WorkloadPaths
  class Path3254
    INDEX = 3254
    MODEL_OFFSETS = [185, 78, 195, 18, 58, 89, 45, 128, 53, 139, 114, 73].freeze
    SALT = 52598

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
