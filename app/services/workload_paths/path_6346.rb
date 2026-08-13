# frozen_string_literal: true

module WorkloadPaths
  class Path6346
    INDEX = 6346
    MODEL_OFFSETS = [93, 52, 47, 116, 145, 194, 97, 78, 106, 157].freeze
    SALT = 51929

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
