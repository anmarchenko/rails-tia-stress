# frozen_string_literal: true

module WorkloadPaths
  class Path6299
    INDEX = 6299
    MODEL_OFFSETS = [98, 70, 142, 4, 159, 189, 107, 88, 8, 36].freeze
    SALT = 91292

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
