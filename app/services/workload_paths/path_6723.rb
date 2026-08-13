# frozen_string_literal: true

module WorkloadPaths
  class Path6723
    INDEX = 6723
    MODEL_OFFSETS = [45, 172, 162, 29, 77, 122].freeze
    SALT = 38946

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
