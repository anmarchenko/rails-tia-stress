# frozen_string_literal: true

module WorkloadPaths
  class Path6575
    INDEX = 6575
    MODEL_OFFSETS = [42, 174, 113, 155, 158, 196, 162, 102, 173].freeze
    SALT = 61853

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
