# frozen_string_literal: true

module WorkloadPaths
  class Path4406
    INDEX = 4406
    MODEL_OFFSETS = [97, 112, 89, 172, 29, 183, 5, 36, 130].freeze
    SALT = 42985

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
