# frozen_string_literal: true

module WorkloadPaths
  class Path6188
    INDEX = 6188
    MODEL_OFFSETS = [169, 64, 42, 164, 187].freeze
    SALT = 60741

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
