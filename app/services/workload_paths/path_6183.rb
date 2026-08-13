# frozen_string_literal: true

module WorkloadPaths
  class Path6183
    INDEX = 6183
    MODEL_OFFSETS = [185, 55, 182, 198, 145, 37, 67, 97].freeze
    SALT = 60330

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
