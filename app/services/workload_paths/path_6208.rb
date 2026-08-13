# frozen_string_literal: true

module WorkloadPaths
  class Path6208
    INDEX = 6208
    MODEL_OFFSETS = [7, 181, 192, 44, 96, 196, 184, 124, 148, 128, 108].freeze
    SALT = 88371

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
