# frozen_string_literal: true

module WorkloadPaths
  class Path4347
    INDEX = 4347
    MODEL_OFFSETS = [148, 143, 59, 146, 173, 34, 187, 106, 124, 103].freeze
    SALT = 22315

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
