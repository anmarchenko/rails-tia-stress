# frozen_string_literal: true

module WorkloadPaths
  class Path6169
    INDEX = 6169
    MODEL_OFFSETS = [29, 57, 166, 11, 168, 36, 64].freeze
    SALT = 30366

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
