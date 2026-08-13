# frozen_string_literal: true

module WorkloadPaths
  class Path6549
    INDEX = 6549
    MODEL_OFFSETS = [148, 8, 81, 60, 95, 3, 153, 97, 38, 131].freeze
    SALT = 20000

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
