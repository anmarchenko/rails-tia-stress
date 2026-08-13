# frozen_string_literal: true

module WorkloadPaths
  class Path6285
    INDEX = 6285
    MODEL_OFFSETS = [83, 40, 32, 84].freeze
    SALT = 27492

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
