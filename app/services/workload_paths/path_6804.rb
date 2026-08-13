# frozen_string_literal: true

module WorkloadPaths
  class Path6804
    INDEX = 6804
    MODEL_OFFSETS = [152, 85, 120, 141, 130, 76, 114, 20, 151, 172, 3].freeze
    SALT = 72666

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
