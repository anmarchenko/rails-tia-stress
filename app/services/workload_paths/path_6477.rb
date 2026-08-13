# frozen_string_literal: true

module WorkloadPaths
  class Path6477
    INDEX = 6477
    MODEL_OFFSETS = [148, 76, 29, 96, 4, 195].freeze
    SALT = 71011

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
