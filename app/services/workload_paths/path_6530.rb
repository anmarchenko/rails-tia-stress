# frozen_string_literal: true

module WorkloadPaths
  class Path6530
    INDEX = 6530
    MODEL_OFFSETS = [183, 178, 134, 36, 24, 190, 89, 3, 124, 64, 129, 172].freeze
    SALT = 58240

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
