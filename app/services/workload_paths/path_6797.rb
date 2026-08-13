# frozen_string_literal: true

module WorkloadPaths
  class Path6797
    INDEX = 6797
    MODEL_OFFSETS = [147, 193, 179, 196, 151, 130].freeze
    SALT = 13564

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
