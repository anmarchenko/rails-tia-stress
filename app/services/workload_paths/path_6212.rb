# frozen_string_literal: true

module WorkloadPaths
  class Path6212
    INDEX = 6212
    MODEL_OFFSETS = [1, 141, 84, 137, 11, 169, 5].freeze
    SALT = 28184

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
