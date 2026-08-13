# frozen_string_literal: true

module WorkloadPaths
  class Path6017
    INDEX = 6017
    MODEL_OFFSETS = [69, 125, 16, 18, 109, 190, 145, 126, 110, 176, 105, 138].freeze
    SALT = 82144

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
