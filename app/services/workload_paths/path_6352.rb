# frozen_string_literal: true

module WorkloadPaths
  class Path6352
    INDEX = 6352
    MODEL_OFFSETS = [55, 164, 51, 198, 30, 114, 151, 193, 161, 91, 62].freeze
    SALT = 68404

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
