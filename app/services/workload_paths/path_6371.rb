# frozen_string_literal: true

module WorkloadPaths
  class Path6371
    INDEX = 6371
    MODEL_OFFSETS = [6, 48, 184, 29, 37, 11, 4, 97, 170, 32, 109].freeze
    SALT = 72518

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
