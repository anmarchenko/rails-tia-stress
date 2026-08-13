# frozen_string_literal: true

module WorkloadPaths
  class Path6258
    INDEX = 6258
    MODEL_OFFSETS = [49, 196, 69, 45, 137, 114, 140, 57, 43].freeze
    SALT = 32090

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
