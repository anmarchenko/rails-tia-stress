# frozen_string_literal: true

module WorkloadPaths
  class Path6254
    INDEX = 6254
    MODEL_OFFSETS = [193, 142, 57, 53, 47, 182, 145, 160, 48].freeze
    SALT = 74335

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
