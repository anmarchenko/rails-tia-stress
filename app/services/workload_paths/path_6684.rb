# frozen_string_literal: true

module WorkloadPaths
  class Path6684
    INDEX = 6684
    MODEL_OFFSETS = [36, 128, 176, 83, 32].freeze
    SALT = 34508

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
