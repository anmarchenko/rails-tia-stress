# frozen_string_literal: true

module WorkloadPaths
  class Path6434
    INDEX = 6434
    MODEL_OFFSETS = [126, 146, 186, 11, 115, 33, 73, 176, 70].freeze
    SALT = 61923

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
